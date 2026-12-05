# import HTTP.WebSockets: open as OpenWS, send as SendWS;
# import JSON: parse as JSONParse, json as JSONSon;
# import HTTP: get as HTTPGet;

module LuaCord
    using HTTP;
    using JSON;

    import HTTP.WebSockets: receive as ReceiveWS, open as OpenWS, send as SendWS;
    import JSON: parse as JSONParse, json as JSONSon;
    import HTTP: get as HTTPGet;

    const PORT = 6999;
    
    function GetInitScript( )
        local Environment = read( "utilities/environment.lua", String );

        local Fengari = String( HTTPGet( "https://cdn.jsdelivr.net/npm/fengari-web@0.1.4/dist/fengari-web.js" ).body );
        local Plugins = GetPlugins();

        return """
        ( async ( ) => {
            const Exports = window.exports;
            const Module = window.module;

            await new Promise( ( Complete, Cancel ) => {
                try {
                    window.module = window.exports = undefined;
                    $Fengari;

                    Complete( );
                } catch ( Error ) {
                    Cancel( Error );
                } finally {
                    const FengariExports = window.exports;

                    window.exports = Exports;
                    window.module = Module;

                    if ( FengariExports ) {
                        window.fengari = FengariExports;
                    }
                }
            } );

            const Fengari = window.fengari;

            if ( !Fengari ) {
                return;
            }

            const Environment = $( JSONSon( Environment ) );

            for ( const String of $( JSONSon( Plugins ) ) ) {
                try {
                    await Fengari.load( Environment + "\\n" + String )( );
                } catch ( Result ) {
                    console.error( "[luacord] plugin error:", Result );
                }
            }

            return $( length( Plugins ) );
        } )( )
        """;
    end

    function LaunchDiscord( )
        run( pipeline( ignorestatus( `taskkill /im Discord.exe /f` ); stdout = devnull, stderr = devnull ) );

        local Apps = filter( Path -> startswith( basename( Path ), "app-" ), readdir( joinpath( ENV[ "LOCALAPPDATA" ], "Discord" ); join = true ) );
        # println( Apps );

        local Latest = argmax( Path -> VersionNumber( chopprefix( basename( Path ), "app-" ) ), Apps );

        run( detach( `$( joinpath( Latest, "Discord.exe" ) ) --remote-debugging-port=$PORT` ); wait = false );
    end

    function GetPlugins( )
        local Result = [ ];

        for File in readdir( "plugins" )
            if ( !endswith( File, ".lua" ) )
                continue;
            end

            push!( Result, read( joinpath( "plugins", File ), String ) );
        end

        return Result;
    end

    function Initiate( )
        local Script = GetInitScript( );
        local URL = GetURL( );

        local Socket = OpenWS( URL );
        SendWS( Socket, JSONSon( Dict( 
            "params" => Dict( 
                "returnByValue" => true,
                "expression" => Script
            ),

            "method" => "Runtime.evaluate", 
            "id" => 3 
        ) ) );

        sleep( 1 );
    end

    function GetURL( )
        while ( true )
            local Pages = JSONParse( String( HTTPGet( "http://127.0.0.1:$PORT/json"; read_idle_timeout = 2 ).body ) );
            local Page = findfirst( function( Site )
                if ( Site[ "type" ] != "page" )
                    return;
                end

                return occursin( "discord.com", Site[ "url" ] );
            end, Pages );

            if ( Page === nothing )
                sleep( 1 );

                continue;
            end

            return String( Pages[ Page ][ "webSocketDebuggerUrl" ] );
        end
    end
end

function ( @main )( Arguments )
    LuaCord.LaunchDiscord( );
    LuaCord.Initiate( );

    return 0;
end

# LuaCord.LaunchDiscord( );
# LuaCord.Initiate( );