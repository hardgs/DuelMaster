-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91946859, "Incarnated Machine Angel", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your \"Cyber Angel\" Ritual Monsters cannot be destroyed by battle. When you take damage by battle or an opponent's card effect: You can Tribute 1 \"Cyber Angel\" Ritual Monster from your hand or field; Special Summon 1 \"Cyber Angel\" Ritual Monster from your hand. (This is treated as a Ritual Summon.) Y",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "cyber angel" }, kind = "monster", isRitual = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "cyber angel" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
