package ui.newSoulSkill
{
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   
   public class SkillRecommendView
   {
      
      private var m_content:MovieClip;
      
      private var m_soulSkillData:SoulSlotData;
      
      private var m_orbmentSoulData:SoulSlotData;
      
      private var m_orbmentSkillId:int;
      
      private var m_pvpRecommendList:Array;
      
      private var m_pveRecommendList:Array;
      
      private var m_itemPVPVec:Vector.<SkillRvItem>;
      
      private var m_itemPVEVec:Vector.<SkillRvItem>;
      
      public function SkillRecommendView(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_itemPVPVec = new Vector.<SkillRvItem>();
         m_itemPVEVec = new Vector.<SkillRvItem>();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_itemPVPVec.push(new SkillRvItem(m_content["fla_mcRecommend1"]["fla_mcSkillItem" + (_loc2_ + 1)],_loc2_ + 1,1));
            m_itemPVEVec.push(new SkillRvItem(m_content["fla_mcRecommend2"]["fla_mcSkillItem" + (_loc2_ + 1)],_loc2_ + 1,2));
            _loc2_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_itemPVPVec[_loc1_].update(m_pvpRecommendList && _loc1_ < m_pvpRecommendList.length ? m_pvpRecommendList[_loc1_] : null);
            m_itemPVEVec[_loc1_].update(m_pveRecommendList && _loc1_ < m_pveRecommendList.length ? m_pveRecommendList[_loc1_] : null);
            _loc1_++;
         }
      }
      
      public function setRecommendData(param1:Array, param2:Array) : void
      {
         m_pvpRecommendList = param1;
         m_pveRecommendList = param2;
         update();
      }
      
      public function setSoulSkillData(param1:SoulSlotData) : void
      {
         m_soulSkillData = param1;
      }
      
      public function setOrbmentSkillData(param1:SoulSlotData, param2:int) : void
      {
         m_orbmentSoulData = param1;
         m_orbmentSkillId = param2;
      }
      
      public function get soulSkillData() : SoulSlotData
      {
         return m_soulSkillData;
      }
      
      public function get orbmentSoulData() : SoulSlotData
      {
         return m_orbmentSoulData;
      }
      
      public function get orbmentSkillId() : int
      {
         return m_orbmentSkillId;
      }
   }
}

