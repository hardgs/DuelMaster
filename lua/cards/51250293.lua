-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51250293, "Majespecter Wind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you activate this card, you can also Tribute 1 WIND Spellcaster monster; Special Summon 1 \"Majespecter\" monster from your hand or GY, or if you Tributed a monster at activation, you can Special Summon 1 \"Majespecter\" monster from your Deck instead.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Spellcaster", attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "majespecter" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
