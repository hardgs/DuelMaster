-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34876719, "N.As.H. Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle while a \"Number\" monster is on the field.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can detach 2 materials from this card; attach 1 \"Number\" Xyz Monster from your Extra Deck to this card as material that has a number between \"101\" and \"107\" in its name, then you can attach 1 other face-up monster on the field to this card as material.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
