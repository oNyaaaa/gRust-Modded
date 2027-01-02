local COMPASS_STRIP = Material("ui/compass_strip.png", "noclamp smooth")
local COMPASS_MASK = Material("ui/compass_mask.png", "noclamp smooth")
local COMPASS_ALPHA = 225
hook.Add("HUDPaint", "gRust.Compass", function()
	if not gRust.Hud.ShouldDraw then return end
	local pl = LocalPlayer()
	local scaling = gRust.Hud.Scaling
	local scrw, scrh = ScrW(), ScrH()
	local maskw = 1536 * scaling
	local w = 4096 * scaling
	local h = 64 * scaling
	local x = scrw * 0.5 - w * 0.5
	local y = 0
	local rot = (pl:EyeAngles().y - 90) * (w / 360)
	local maskx = scrw * 0.5 - maskw * 0.5
	local masky = 0
	local plyrot = EyeAngles().y + (gRust_ALTANGLES and gRust_ALTANGLES.y or 0)
	local scrW, h = ScrW(), 48
	local scrW2 = scrW / 2
	local compassW = 1850
	local waypoints = gRust.Map.Waypoints
	if waypoints then
		local maskWidth = scrW * 0.7
		local maskLeft = (scrW - maskWidth) * 0.5
		local maskRight = maskLeft + maskWidth
		local iconSize = ScrH() * 0.025
		for i = 1, #waypoints do
			local wp = waypoints[i]
			if not IsValid(wp) or not wp.RealPos then continue end
			local relativePos = wp.RealPos - pl:GetPos()
			local dist = relativePos:Length()
			if dist < 100 then continue end
			local ang = math.deg(math.atan2(relativePos.y, relativePos.x))
			local degOnCompass = (-ang + plyrot) * (compassW / 360)
			local baseX = degOnCompass + scrW2 - iconSize * 0.5
			for offset = -compassW, compassW, compassW do
				local x = baseX + offset
				if x + iconSize > maskLeft and x < maskRight then
					local color = wp.MarkerColor or color_white
					surface.SetDrawColor(color.r, color.g, color.b, 255)
					surface.SetMaterial(gRust.GetIcon("map.waypoint"))
					surface.DrawTexturedRect(x, ScrH() * 0.0025, iconSize, iconSize)
				end
			end
		end
	end

	gRust.StartMask()
	surface.SetDrawColor(255, 255, 255, COMPASS_ALPHA)
	surface.SetMaterial(COMPASS_STRIP)
	surface.DrawTexturedRect(x + rot, y, w, h)
	surface.SetDrawColor(255, 255, 255, COMPASS_ALPHA)
	surface.SetMaterial(COMPASS_STRIP)
	surface.DrawTexturedRect(x + rot + w, y, w, h)
	gRust.EndMask(maskx, masky, maskw, h, COMPASS_MASK)
	local pinw = 8 * scaling
	local pinh = 14 * scaling
	local pinThickness = math.Round(2 * scaling)
	surface.SetDrawColor(0, 0, 0)
	surface.DrawRect(scrw * 0.5 - pinw * 0.5, 0, pinw, pinh)
	surface.SetDrawColor(255, 255, 255)
	surface.DrawRect(scrw * 0.5 - pinw * 0.5 + pinThickness, 0, pinw - pinThickness * 2, pinh - pinThickness)
end)