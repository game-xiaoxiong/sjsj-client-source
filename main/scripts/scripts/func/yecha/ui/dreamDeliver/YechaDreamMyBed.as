package func.yecha.ui.dreamDeliver
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class YechaDreamMyBed extends CommonSubUI
   {
      
      private var m_mcHand:MovieClip;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_txtDreamHave:TextField;
      
      private var m_funcData:YechaData;
      
      public function YechaDreamMyBed(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcHand = m_content["fla_mcHand"];
         m_btnOpen = m_content["fla_btnOpen"];
         m_txtDreamHave = m_content["fla_txtDreamBagHave"];
         m_btnOpen.addEventListener("click",onOpenClick);
         m_funcData = YechaControl.getInstance().funcData;
      }
      
      private function onOpenClick(param1:MouseEvent) : void
      {
         (m_parentPanel as YechaDreamDeliver).startShakeBag();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_txtDreamHave.text = m_funcData.myDreamBagData.yechaDreamBagData.dreamBagHaveNum.toString();
      }
   }
}

