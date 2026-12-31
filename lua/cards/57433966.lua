-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57433966, "Danger! Excitement! Mystery!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 Level 5 or higher \"Danger!\" monster; add 1 Level 4 or lower \"Danger!\" monster from your Deck to your hand. You cannot Special Summon monsters for the rest of this turn after this card resolves, except \"Danger!\" monsters. Excitement! Mystery!\" per turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "danger!" }, kind = "monster", levelMin = 5 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "danger!" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
