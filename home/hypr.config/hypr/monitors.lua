------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor(
    { -- Gigabyte M27Q
        output   = "DP-4",
        mode     = "2560x1440@144",
        position = "0x0",
        scale    = 1,
    }
)
hl.monitor(
    { -- Dell UltraSharp 27
        output   = "DP-5",
        mode     = "2560x1440@60",
        position = "2560x0",
        scale    = 1,
    }
)
hl.monitor(
    { -- XPPen 12 Pro
        output   = "HDMI-A-2",
        mode     = "1920x1080@60",
        position = "0x1440",
        scale    = 1, --maybe 1.2, auto is 1.5
    }
)
