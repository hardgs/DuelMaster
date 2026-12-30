// GENERATED from 93013676.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(93013676, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (len(g.spellTraps(g.player).filter((st) => {
          return (g.flag(st, "equip") === t.uid);
        })) * 500);
      },
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "This card gains 500 ATK for each Equip Card equipped to this card.",
  });
}, { name: "Maha Vailo" });
