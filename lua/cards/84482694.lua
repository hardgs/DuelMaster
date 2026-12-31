-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84482694, "Charged-Up Heraldry", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 monster; Special Summon 2 \"Heraldic Beast\" monsters from your Deck in Defense Position, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn after this card resolves, except Psychic or Machine monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
