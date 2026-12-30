// GENERATED from 53714009.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(53714009, (c) => {
  c.continuous({
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.card.uid);
    },
    description: "1 Tuner + 1 or more non-Tuner monsters\nDuring battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent. This card gains 300 ATK each time it inflicts Battle Damage to your opponent.",
  });
}, { name: "Flamvell Uruquizas" });
