package newFunc.weekActivityLimit
{
   import control.practiceTower.PracticeTowerControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.fairRace.FairRaceControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class ChallengeItem extends CommonSubUI
   {
      
      private var m_uiIndex:int;
      
      private var m_btnGo:F_button;
      
      private var m_txtLeftCount:TextField;
      
      private var m_txtPassScore:TextField;
      
      private var m_mcBg:MovieClip;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_xml:Object;
      
      public function ChallengeItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_uiIndex = param3;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      private function initName() : void
      {
         m_btnGo = new F_button(m_content["fla_btnGo"] as SimpleButton);
         m_btnGo.addEventListener("click",onClick);
         m_txtLeftCount = m_content["fla_txtLeftCount"];
         m_txtPassScore = m_content["fla_txtPassScore"];
         m_mcBg = m_content["fla_mcBg"] as MovieClip;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         switch(m_uiIndex - 1)
         {
            case 0:
               PracticeTowerControl.getInstance().onOpenJianzhong();
               this.hide();
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(181082);
               this.hide();
               break;
            case 2:
               break;
            case 3:
               BeastWorldControl.getInstance().openPanel();
               this.hide();
               break;
            case 4:
               PracticeTowerControl.getInstance().onOpenSpeed();
               this.hide();
               break;
            case 5:
               FairRaceControl.getInstance().openPanel();
               this.hide();
         }
      }
      
      private function hide() : void
      {
         WeekActivityLimitControl.getInstance().closePanel();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = [];
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(!m_content)
         {
            return;
         }
         if(m_uiIndex == 5)
         {
            m_content.visible = false;
         }
         m_mcBg.gotoAndStop(m_uiIndex);
         m_txtPassScore.text = WeekActivityLimitControl.getInstance().getPassScoreByType(m_uiIndex);
         var _loc4_:Array = [];
         _loc4_ = WeekActivityLimitControl.getInstance().m_challengePassArr;
         if(_loc4_.length > 0)
         {
            _loc3_ = int(_loc4_[m_uiIndex]);
         }
         var _loc2_:Array = [];
         _loc2_ = WeekActivityLimitControl.getInstance().m_challengeCountLimitArr;
         if(_loc2_.length > 0)
         {
            _loc1_ = int(_loc2_[m_uiIndex]);
         }
         m_txtLeftCount.text = "次数:" + _loc3_ + "/" + _loc1_;
         m_btnGo.visible = m_uiIndex != 3;
      }
   }
}

