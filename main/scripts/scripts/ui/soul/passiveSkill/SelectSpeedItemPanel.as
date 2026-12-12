package ui.soul.passiveSkill
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SelectSpeedItemPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_itemVec:Vector.<UseSpeedItemGrid>;
      
      private var m_contentStr:String = "";
      
      public function SelectSpeedItemPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         var _loc3_:int = PassiveSkillControl.getInstance().soulIndex;
         if(PassiveSkillControl.getInstance().soulIndex == 0)
         {
            m_contentStr = "";
         }
         else
         {
            m_contentStr = "_" + PassiveSkillControl.SOUL_NAME[PassiveSkillControl.getInstance().soulIndex];
         }
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PassiveSkill_UseItem" + m_contentStr) as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:UseSpeedItemGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_itemVec = new Vector.<UseSpeedItemGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            _loc2_ = new UseSpeedItemGrid(m_content["fla_mcRace"]["fla_mcReward" + _loc1_],_loc1_);
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         switch(PassiveSkillControl.getInstance().soulIndex)
         {
            case 0:
               m_resourceName = "PassiveSkill_RES";
               m_className = "SJ_PassiveSkill_UseItem";
               break;
            default:
               m_resourceName = "PassiveSkill_RES_" + PassiveSkillControl.SOUL_NAME[PassiveSkillControl.getInstance().soulIndex];
               m_className = "SJ_PassiveSkill_UseItem_" + PassiveSkillControl.SOUL_NAME[PassiveSkillControl.getInstance().soulIndex];
         }
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_itemVec[_loc1_].refresh();
            _loc1_++;
         }
      }
   }
}

