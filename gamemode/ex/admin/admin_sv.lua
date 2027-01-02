util.AddNetworkString("xadmin_sendmsg")
net.Receive("xadmin_sendmsg", function(len, ply)
    if not ply:IsAdmin() then return end
    local tokick = net.ReadEntity()
    print(ply,tokick)
    for k, v in pairs(gRust.Why.Because.Admin) do
        v.func(ply, tokick, "Noob")
    end
end)