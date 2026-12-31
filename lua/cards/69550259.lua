-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69550259, "Speedroid Block-n-Roll", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Synchro Material: You can Special Summon 1 \"Speedroid Token\" (Machine/WIND/ATK 0/DEF 0) with a Level equal to the original Level of the Synchro Monster that used this card as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "speedroid token" }, race = "Machine", attribute = "WIND", kind = "monster", isSynchro = true, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
