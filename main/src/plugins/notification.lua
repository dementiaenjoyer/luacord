CreateStyle( [=[
    .SaNotification {
        position: fixed;
        top: 24px;
        right: 24px;
        z-index: 2147483647;

        display: flex;
        align-items: center;
        gap: 12px;

        width: 340px;
        padding: 14px 16px;
        box-sizing: border-box;

        color: var(--header-primary, #f2f3f5);
        background: var(--background-floating, #232428);
        border: 1px solid rgba(255,255,255,.06);
        border-radius: 8px;

        box-shadow: 0 8px 24px rgba(0,0,0,.35);

        animation: SaNotificationIn .3s cubic-bezier(.22,1,.36,1) both, SaNotificationOut .3s ease 4.7s forwards;
    }

    .SaNotificationIcon {
        flex: none;
        display: flex;
        align-items: center;
        justify-content: center;

        width: 36px;
        height: 36px;
        border-radius: 50%;

        color: #fff;
        background: #5865f2;

        font-size: 19px;
        font-weight: 700;
    }

    .SaNotificationContent {
        flex: 1;
        min-width: 0;
    }

    .SaNotificationTitle {
        margin-bottom: 3px;
        font-size: 14px;
        font-weight: 600;
        color: var(--header-primary, #f2f3f5);
    }

    .SaNotificationMessage {
        font-size: 13px;
        line-height: 18px;
        color: var(--header-secondary, #b5bac1);
        overflow-wrap: anywhere;
    }

    .SaNotificationClose {
        flex: none;
        padding: 2px 5px;
        color: #b5bac1;
        background: none;
        border: none;
        cursor: pointer;
        font-size: 20px;
    }

    .SaNotificationClose:hover {
        color: #fff;
    }

    @keyframes SaNotificationIn {
        from {
            opacity: 0;
            transform: translateX(30px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    @keyframes SaNotificationOut {
        to {
            opacity: 0;
            transform: translateX(30px);
        }
    }
]=], "SaNotificationStyle" );

local function Notify( Message, Title )
    local Notification = CreateElement( {
        className = "SaNotification"
    }, DocumentObject.body, "div" );

    local Content = CreateElement( {
        className = "SaNotificationContent"
    }, Notification, "div" );

    CreateElement( {
        className = "SaNotificationTitle",
        textContent = Title
    }, Content, "div" );

    CreateElement( {
        className = "SaNotificationMessage",
        textContent = Message
    }, Content, "div" );

    local Close = CreateElement( {
        className = "SaNotificationClose",
        textContent = "×"
    }, Notification, "button" );

    Notification : addEventListener( "animationend", function( Event )
        if ( Event.animationName ~= "SaNotificationOut" ) then
            return;
        end

        Notification : remove( );
    end )

    Close : addEventListener( "click", function( )
        Notification : remove( );
    end )

    return Notification;
end

Notify( "hello", "luacord" );