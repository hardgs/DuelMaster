-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55154344, "Ryu-Ge Realm - Wyrm Winds", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only control 1 \"Ryu-Ge Realm - Wyrm Winds\". Any monster sent from the field to the GY during your opponent's turn is banished instead. \"Ryu-Ge\" Pendulum Monsters, and Level 10 or higher monsters whose original Type is Wyrm, that you control, gain this effect.\n\u{25cf} Once per opponent's turn (Quic",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "spelltrap", filter = { names = { "ryu-ge" }, kind = "spell", isContinuous = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
