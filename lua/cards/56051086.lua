-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56051086, "Number 43: Manipulator of Souls", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card, then target 1 \"Number\" monster in your Graveyard; equip that target to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "number" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While equipped with a \"Number\" card, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
end)
