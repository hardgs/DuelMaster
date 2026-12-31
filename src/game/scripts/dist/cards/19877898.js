// GENERATED from 19877898.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19877898, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card was Special Summoned by the effect of \"Ultimate Insect LV5\", while it remains on the field all your opponent's monsters lose 700 ATK and DEF.",
    stat: {
      atk: -700,
      def: -700,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["ultimate insect lv5"],
        race: "Insect",
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Ultimate Insect LV7" });
