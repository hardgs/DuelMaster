-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33017964, "Illusion Gate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay half your LP; destroy as many monsters your opponent controls as possible, then you can Special Summon 1 monster from your opponent's GY to your field, ignoring its Summoning conditions. You can only apply this effect of \"Illusion Gate\" once per Duel.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
