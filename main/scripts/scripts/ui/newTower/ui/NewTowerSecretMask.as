package ui.newTower.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerData;
   import ui.prompt.PromptControl;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class NewTowerSecretMask extends CommonSubUI
   {
      
      private var m_mcGlow:MovieClip;
      
      private var m_txtClueNum:TextField;
      
      private var m_enoughNum:int;
      
      private var m_enough:Boolean = false;
      
      private var m_exposed:Boolean = false;
      
      private var m_funcData:NewTowerData;
      
      public function NewTowerSecretMask(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_mcGlow = m_content["fla_mcGlow"];
         m_txtClueNum = m_content["fla_txtClueNum"];
         m_txtClueNum.mouseEnabled = false;
         m_enoughNum = countLastClue(m_uiIndex);
         m_funcData = NewTowerControl.getInstance().funcData;
         m_content.addEventListener("click",onMaskClick);
         (m_content as MovieClip).buttonMode = true;
         updateWhenFirst();
      }
      
      public function updateWhenFirst() : void
      {
         var _loc1_:int = m_funcData.clueNum;
         m_txtClueNum.text = int((_loc1_ > m_enoughNum ? m_enoughNum : _loc1_) / m_enoughNum * 100) + "%";
         if(_loc1_ < countLastClue(m_uiIndex - 1))
         {
            m_txtClueNum.visible = false;
         }
         else
         {
            m_txtClueNum.visible = true;
         }
         if(_loc1_ >= m_enoughNum)
         {
            m_enough = true;
            m_exposed = true;
            TweenUtil.tweenTo(m_content,0.8,{"alpha":0});
         }
      }
      
      private function countLastClue(param1:int) : int
      {
         return (1 + param1) * param1 / 2;
      }
      
      protected function onMaskClick(param1:MouseEvent) : void
      {
         if(m_exposed)
         {
            onShowInformation();
            return;
         }
         if(m_enough)
         {
            this.m_content.removeEventListener("click",onMaskClick);
            TweenUtil.tweenTo(m_content,0.8,{
               "alpha":0,
               "onComplete":onShowInformation
            });
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("收集残卷开启情报");
         }
      }
      
      private function onShowInformation(param1:* = null) : void
      {
         m_exposed = true;
         this.m_content.addEventListener("click",onMaskClick);
         NewTowerControl.getInstance().openInformationPanel(m_uiIndex);
      }
      
      public function update() : void
      {
         var _loc1_:int = m_funcData.clueNum;
         var _loc2_:String = int((_loc1_ > m_enoughNum ? m_enoughNum : _loc1_) / m_enoughNum * 100) + "%";
         if(_loc1_ < countLastClue(m_uiIndex - 1))
         {
            m_txtClueNum.visible = false;
         }
         else
         {
            m_txtClueNum.visible = true;
         }
         if(_loc1_ >= m_enoughNum && !m_enough)
         {
            m_mcGlow.visible = true;
            m_mcGlow.gotoAndPlay(1);
            m_enough = true;
            m_txtClueNum.htmlText = "<font color=\'#00FF00\'>" + _loc2_ + "</font>";
         }
         else if(!m_enough)
         {
            m_mcGlow.visible = false;
            m_mcGlow.stop();
            m_enough = false;
            m_txtClueNum.htmlText = _loc2_;
         }
      }
   }
}

