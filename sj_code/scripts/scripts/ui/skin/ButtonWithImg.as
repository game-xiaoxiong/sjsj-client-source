package ui.skin
{
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class ButtonWithImg extends StatefulSkinBase
   {
      
      private static var TYPE_DIC:Dictionary = new Dictionary();
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_downState:DisplayObject;
      
      private var m_img:DisplayObject;
      
      public function ButtonWithImg(param1:String = "BtnSkin_Gphone_Soul")
      {
         super();
         this.init();
         this.m_img = UIFactory.getBitmap(param1);
         this.m_img.x = 2;
         this.m_img.y = 3;
         addChild(this.m_img);
      }
      
      private function init() : void
      {
         this.m_upState = UIFactory.getBitmap("BtnSkin_Gphone_Btn_Up");
         addChild(this.m_upState);
         this.m_overState = UIFactory.getBitmap("BtnSkin_Gphone_Btn_Over");
         addChild(this.m_overState);
         this.m_overState.visible = false;
         this.m_downState = UIFactory.getBitmap("BtnSkin_Gphone_Btn_Down");
         addChild(this.m_downState);
         this.m_downState.visible = false;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         var _loc4_:DisplayObject = null;
         super.updateDisplayList(param1,param2,param3);
         this.resetState();
         switch(param3)
         {
            case StatelessType.UP:
               _loc4_ = this.m_upState;
               break;
            case StatelessType.OVER:
               _loc4_ = this.m_overState;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.m_downState;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
            _loc4_.width = param1;
            _loc4_.height = param2;
         }
      }
      
      private function resetState() : void
      {
         this.m_upState.visible = false;
         this.m_overState.visible = false;
         this.m_downState.visible = false;
      }
   }
}

