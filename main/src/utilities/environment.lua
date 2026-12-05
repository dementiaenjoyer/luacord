JavaScript = require( "js" );

local JavaScriptGlobal = JavaScript.global;
DocumentObject = JavaScriptGlobal.document;
WindowObject = JavaScriptGlobal;

local ClientStorage = { }; do
    function ClientStorage : SetItem( Index, Value )
        ClientStorage[ Index ] = Value;
    end

    function ClientStorage : GetItem( Index )
        return ClientStorage[ Index ];
    end

    storage = ClientStorage;
end

local LuaCord = { }; do
    local function CreateElement( Properties, Parent, Tag )
        local Element = DocumentObject : createElement( Tag );

        for Index, Value in pairs( Properties or { } ) do
            Element[ Index ] = Value;
        end

        if ( Parent ) then
            Parent : appendChild( Element );
        end

        return Element;
    end

    local function CreateStyle( Source, Id )
        local Nothing, Element = JavaScript.null, DocumentObject : getElementById( Id );

        if ( not Source ) then
            if ( Element ~= Nothing ) then
                Element : remove( );
            end

            return
        end

        if ( Element == Nothing ) then
            Element = CreateElement( {
                [ "id" ] = Id 
            }, DocumentObject.head, "style" );
        end Element.textContent = Source;

        return Element;
    end

    LuaCord.CreateElement = CreateElement;
    LuaCord.CreateStyle = CreateStyle;

    for Index, Value in pairs( LuaCord ) do
        _G[ Index ] = Value;
    end
end