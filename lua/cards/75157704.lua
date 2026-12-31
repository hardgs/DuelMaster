-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75157704, "Dual Avatar Compact", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: Banish 1 \"Dual Avatar\" Spell/Trap from your GY, except \"Dual Avatar Compact\"; this card's effect becomes that Spell/Trap's effect when that card is activated.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "dual avatar" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
