-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20934683, "Azamina Debtors", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During the Main Phase: Reveal 1 \"Azamina\" Fusion Monster in your Extra Deck, and for every 4 Levels it has (round down), send 1 \"Sinful Spoils\" card from your hand and/or field to the GY (if face-down, reveal it), then Special Summon that revealed monster. (This is treated as a Fusion Summon.) Durin",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "azamina" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
