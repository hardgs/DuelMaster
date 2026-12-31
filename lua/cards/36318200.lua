-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36318200, "Uniflora, Mystical Beast of the Forest", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If all the monsters in your Graveyard are Beast-Type: You can Tribute this card; Special Summon 1 Beast-Type monster from your hand or Graveyard, except \"Uniflora, Mystical Beast of the Forest\", but it cannot attack this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
