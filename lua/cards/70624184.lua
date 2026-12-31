-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70624184, "Constellar Rasalhague", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card; Special Summon 1 \"Constellar\" monster from your hand or Graveyard in face-up Defense Position, except \"Constellar Rasalhague\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "constellar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
