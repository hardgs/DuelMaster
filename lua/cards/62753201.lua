-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62753201, "Borrel Cooling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Rokket\" monster, then target 1 \"Borrel\" Link Monster you control; equip it with this card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "rokket" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "borrel" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card is equipped to a monster by this effect, the equipped monster gains this effect.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn (Quick Effect): You can target 1 monster you control; it cannot be" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
    end,
  }
end)
