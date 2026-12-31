-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27331568, "Magnificent Machine Angel", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Cyber Angel\" Ritual Monster from your hand or field, then target 1 LIGHT Fairy monster you control; it gains ATK/DEF equal to the Level the monster had when Tributed x 200, until the end of this turn. This turn, if it battles an opponent's monster that was Special Summoned from the Extra ",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "cyber angel" }, kind = "monster", isRitual = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Fairy", attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
