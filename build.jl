
import JuliaC: bundle_products as BundleProducts, compile_products as CompileProducts, link_products as LinkProducts, BundleRecipe, ImageRecipe, LinkRecipe;
import Pkg: Pkg as Package;

const CLONE_DEPENDENCIES = true;

let Folder = "main";
    rm( joinpath( Folder, "Manifest.toml" ); force = true );
    rm( joinpath( Folder, "Project.toml" ); force = true );

    let Packages
        Package.activate( Folder );

        Package.add( [ "HTTP", "JSON" ] );
        Package.instantiate( );
        Package.activate( );
    end

    let Build
        local Image = ImageRecipe( output_type = "--output-exe", file = joinpath( Folder, "src", "luacord.jl" ), project = Folder, trim_mode = "no", verbose = true );
        local Link = LinkRecipe( image_recipe = Image, outname = "build/luacord" );

        CompileProducts( Image );
        LinkProducts( Link );

        BundleProducts( BundleRecipe( link_recipe = Link, output_dir = "build" ) );
    end

    if ( CLONE_DEPENDENCIES )
        for Name in [ "plugins", "utilities" ]
            local Target = joinpath( "build", "bin", Name );
            local Source = joinpath( Folder, "src", Name );

            if ( !isdir( Source ) )
                continue;
            end

            rm( Target; recursive = true, force = true ); cp( Source, Target );
        end
    end
end