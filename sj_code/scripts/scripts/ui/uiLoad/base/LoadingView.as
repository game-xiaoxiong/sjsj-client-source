package ui.uiLoad.base
{
   import control.AbsSceneManager;
   import flash.events.MouseEvent;
   import ui.skin.SkinFactory;
   import ui.uiLoad.UILoadControl;
   import wx.component.Button;
   
   public class LoadingView extends LoadingProgress
   {
      
      private var m_closeBtn:Button;
      
      public function LoadingView()
      {
         super();
         layer = AbsSceneManager.LAYER_TOP;
         this.initBackGround();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_closeBtn = new Button();
         this.m_closeBtn.skin = SkinFactory.dreamCloseBtn();
         this.m_closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         addElement(this.m_closeBtn);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_closeBtn.x = 280;
         this.m_closeBtn.y = 50;
      }
      
      private function initBackGround() : void
      {
         graphics.beginFill(0,0.2);
         graphics.drawRect(0,0,measuredWidth,measuredHeight);
         graphics.endFill();
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         UILoadControl.getInstance().closeView();
      }
   }
}

