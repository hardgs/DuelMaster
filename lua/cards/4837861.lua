-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4837861, "Meklord Astro Dragon Triskelion", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this card declares an attack: You can look at your opponent's Extra Deck and equip 1 monster from it to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
