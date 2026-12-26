-- =========================================================================
-- Hyprland 0.56.2 - Pure Lua Overview Module
-- =========================================================================

local is_overview_active = false
local saved_gaps_in = nil
local saved_gaps_out = nil

local function toggle_overview()
    if not is_overview_active then
        -- 1. Save current gap state
        saved_gaps_in = hl.get_config("general.gaps_in")
        saved_gaps_out = hl.get_config("general.gaps_out")

        -- 2. Apply overview visual properties (expanded gaps for visibility/zoom)
        hl.config({
            general = {
                gaps_in = 15,
                gaps_out = 30,
            },
            decoration = {
                dim_inactive = true,
                dim_strength = 0.3,
            }
        })

        -- 3. Toggle Hyprland's special overview workspace / layout zoom dispatch
        hl.dispatch(hl.dsp.workspace.toggle_special("overview"))
        
        hl.notification.create({
            text = "Overview Active",
            timeout = 1500,
            icon = "info"
        })
        is_overview_active = true
    else
        -- Restore original gap and workspace state
        hl.config({
            general = {
                gaps_in = saved_gaps_in or 5,
                gaps_out = saved_gaps_out or 10,
            },
            decoration = {
                dim_inactive = false,
            }
        })

        hl.dispatch(hl.dsp.workspace.toggle_special("overview"))
        is_overview_active = false
    end
end

-- Bind to SUPER + TAB
hl.bind("SUPER + TAB", toggle_overview)

return {
    toggle = toggle_overview
}
