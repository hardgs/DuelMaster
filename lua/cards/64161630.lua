-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64161630, "Purge Ray", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Xyz Monster; during the End Phase, Special Summon from your Extra Deck, 1 \"Number\" monster with the same Type, but 1 Rank lower, as the Tributed monster had when it was on the field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isXyz = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
