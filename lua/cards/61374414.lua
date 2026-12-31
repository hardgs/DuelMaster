-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61374414, "CXyz N.As.Ch. Knight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; Special Summon from your Extra Deck, 1 \"Number\" Xyz Monster that has a number between \"101\" and \"107\" in its name, using this face-up card you control as material, but destroy it during your opponent's next End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
