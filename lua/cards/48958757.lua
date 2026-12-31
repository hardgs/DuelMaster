-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48958757, "Gladiator Beast Claudius", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent activates a monster effect (except during the Damage Step): You can activate the following effect depending on whose turn it is; \u{25cf} Yours: Special Summon 1 \"Gladiator Beast\" monster from your Deck.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Opponent's: Special Summon 1 Level 11 or lower \"Gladiator Beast\" monster from yo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster", levelMax = 11 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
