package func.nation
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class UnitedNationsUnion
   {
      
      private var m_content:MovieClip;
      
      private var m_unionItems:Vector.<UnitedNationsUnionItem>;
      
      private var m_mcNationPic:MovieClip;
      
      private var m_textGlory:F_label;
      
      private var m_textNationName:F_label;
      
      private var m_textRank:F_label;
      
      public function UnitedNationsUnion(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         var _loc1_:UnitedNationsUnionItem = null;
         m_mcNationPic = m_content["fla_mcNationPic"] as MovieClip;
         m_textGlory = new F_label(m_content["fla_mcNationInfo"]["fla_textGlory"] as TextField);
         m_textNationName = new F_label(m_content["fla_mcNationInfo"]["fla_textNationName"] as TextField);
         m_textRank = new F_label(m_content["fla_mcNationInfo"]["fla_textRank"] as TextField);
         this.m_mcNationPic.gotoAndStop(1);
         m_unionItems = new Vector.<UnitedNationsUnionItem>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc1_ = new UnitedNationsUnionItem(m_content["fla_mcNationInfo" + _loc2_] as MovieClip,_loc2_);
            m_unionItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:UnitedNationsUnionItem = null;
         for each(_loc2_ in m_unionItems)
         {
            _loc2_.refresh();
         }
         var _loc3_:int = int(UnitedNationsModule.getInstance().priData[1]);
         m_textNationName.text = UnitedNationsModule.COUNTRY_NAME[_loc3_];
         m_textGlory.text = String(UnitedNationsModule.getInstance().population[_loc3_]);
         var _loc4_:int = UnitedNationsModule.getInstance().getWeeklyRank(_loc3_);
         m_textRank.text = String(_loc4_);
         this.m_mcNationPic.gotoAndStop(_loc4_);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

