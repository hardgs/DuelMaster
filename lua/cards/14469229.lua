-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14469229, "Crystal Keeper", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "If a \"Crystal Beast\" monster you control battles an opponent's monster, during damage calculation (Quick Effect): You can Tribute this card from your hand or face-up field; your battling monster's ATK/DEF become double its original ATK/DEF during that damage calculation only, but it is destroyed at ",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, factor = 2, dur = "permanent" })
    end,
  }
end)
