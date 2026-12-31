-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29085954, "Number 78: Number Archive", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card; your opponent randomly chooses 1 card in your Extra Deck, and if it is a \"Number\" monster that has a number between \"1\" and \"99\" in its name, Special Summon it by using this face-up card you control as the Xyz Material, but banish that monster during the",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
