package func.nation
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.nation.build.UnitedNationsContribute;
   import func.nation.build.UnitedNationsDonate;
   import func.nation.build.UnitedNationsLottery;
   import uiComponent.text.F_label;
   
   public class UnitedNationsBuild
   {
      
      private var m_content:MovieClip;
      
      private var m_popValue:F_label;
      
      private var m_popRank:F_label;
      
      private var m_contribute:UnitedNationsContribute;
      
      private var m_donate:UnitedNationsDonate;
      
      private var m_Lottery:UnitedNationsLottery;
      
      private var m_mcNames:MovieClip;
      
      public function UnitedNationsBuild(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_popValue = new F_label(m_content["fla_txtReputationValue"] as TextField);
         m_popRank = new F_label(m_content["fla_txtReputationRank"] as TextField);
         m_contribute = new UnitedNationsContribute(m_content["fla_mcContribute"] as MovieClip);
         m_donate = new UnitedNationsDonate(m_content["fla_mcDonate"] as MovieClip);
         m_Lottery = new UnitedNationsLottery(m_content["fla_mcLottery"] as MovieClip);
         m_mcNames = m_content["fla_mcNationNames"] as MovieClip;
         m_mcNames.stop();
      }
      
      public function refresh(param1:int) : void
      {
         if(param1 == 6)
         {
            this.m_contribute.refresh();
            return;
         }
         if(param1 == 8)
         {
            this.m_donate.refresh();
            return;
         }
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[1]);
         m_mcNames.gotoAndStop(_loc2_);
         m_popValue.text = String(UnitedNationsModule.getInstance().population[_loc2_]);
         var _loc3_:int = UnitedNationsModule.getInstance().getWeeklyRank(_loc2_);
         m_popRank.text = String(_loc3_);
         this.m_contribute.refresh();
         this.m_Lottery.refresh(param1);
         this.m_donate.refresh();
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

