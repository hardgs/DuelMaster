-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39767432, "Sorcerer of Sebek", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card or your monster this card points to inflicts battle damage to your opponent: You can gain that much LP. If a player gains LP, even during the Damage Step: You can make each player take 1000 damage. You can only use each effect of \"Sorcerer of Sebek\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
