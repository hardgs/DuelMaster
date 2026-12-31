-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56673112, "Imperial Bower", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no other monsters: You can Tribute this card; take 2 different monsters from your Deck among \"Queen's Knight\", \"King's Knight\", and/or \"Jack's Knight\", and either add to your hand or Special Summon each monster.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
