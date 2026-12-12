package func.barracks.godCamp.teamPass
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.teamRank.CampRankControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GodCampTeamPassSubPage extends CommonSubUI
   {
      
      private var m_btnBack:SimpleButton;
      
      private var m_txtMyValue:F_label;
      
      private var m_txtCampValue:F_label;
      
      private var m_btnCampRank:SimpleButton;
      
      private var m_itemVec:Vector.<CampTeamPassGrid>;
      
      public function GodCampTeamPassSubPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:CampTeamPassGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_content.x = -12;
         m_content.y = -165;
         m_btnBack = m_content["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         m_txtMyValue = new F_label(m_content["fla_txtMyValue"]);
         m_txtCampValue = new F_label(m_content["fla_txtCampValue"]);
         m_btnCampRank = m_content["fla_btnCampRank"] as SimpleButton;
         m_btnCampRank.addEventListener("click",onCampRankClick);
         m_itemVec = new Vector.<CampTeamPassGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = new CampTeamPassGrid(_loc1_,m_content["fla_mcItem" + _loc1_]);
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("UPDATE_AUCTION_PASS_DATA",updatePassData);
         this.update();
      }
      
      private function updatePassData(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onCampRankClick(param1:MouseEvent) : void
      {
         CampRankControl.getInstance().openPanel();
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         dispatchEvent(new LocalEvent("SUBPAGE_CLOSE"));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_TeamPass_Mc";
         m_resourceName = "GodCamp_TeamPass";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function update() : void
      {
         var _loc3_:CampTeamPassGrid = null;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         if(m_content)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = m_itemVec[_loc2_];
               _loc1_ = CampRankControl.getInstance().getPassCfg(_loc2_ + 1);
               _loc3_.setData(_loc1_);
               _loc2_++;
            }
            this.m_txtCampValue.text = CampRankControl.getInstance().campValue.toString();
            this.m_txtMyValue.text = CampRankControl.getInstance().myValue.toString();
         }
      }
   }
}

