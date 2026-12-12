package uiComponent.grid
{
   import control.tip.TipControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.tip.F_itemTip;
   
   public class F_GridPack extends F_absGrid
   {
      
      protected var m_LockIcon:MovieClip;
      
      protected var m_mcProtect:MovieClip;
      
      private var m_isLock:Boolean;
      
      private var m_itemTip:F_itemTip;
      
      private var m_protectFun:Function;
      
      public function F_GridPack(param1:int, param2:MovieClip)
      {
         super(param1,param2);
         this.m_itemTip = new F_itemTip(param2);
      }
      
      public function get lock() : Boolean
      {
         return this.m_isLock;
      }
      
      public function set lock(param1:Boolean) : void
      {
         this.m_isLock = param1;
         if(Boolean(this.m_LockIcon))
         {
            this.m_LockIcon.visible = this.m_isLock;
         }
         if(this.m_isLock == false)
         {
            this.m_itemTip.tipContent = "";
         }
      }
      
      public function get protect() : Boolean
      {
         if(Boolean(this.m_mcProtect))
         {
            return this.m_mcProtect.visible;
         }
         return false;
      }
      
      public function set protect(param1:Boolean) : void
      {
         if(Boolean(this.m_mcProtect))
         {
            this.m_mcProtect.visible = param1;
         }
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_itemTip.tipContent = param1;
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         this.m_LockIcon = m_grid["fla_mcLock"];
         if(Boolean(this.m_LockIcon))
         {
            this.m_LockIcon.mouseEnabled = false;
         }
         this.m_mcProtect = m_grid["fla_mcProtect"];
         if(Boolean(this.m_mcProtect))
         {
            this.m_mcProtect.visible = false;
            this.m_mcProtect.addEventListener(MouseEvent.CLICK,this.onProtectClicked);
            this.m_mcProtect.addEventListener(MouseEvent.MOUSE_OVER,this.onProtectOver);
            this.m_mcProtect.addEventListener(MouseEvent.MOUSE_OUT,this.onProtectOut);
         }
      }
      
      private function onProtectClicked(param1:MouseEvent) : void
      {
         if(this.m_protectFun != null)
         {
            this.m_protectFun(m_gridID);
         }
      }
      
      private function onProtectOver(param1:MouseEvent) : void
      {
         if(Boolean(m_icon))
         {
            TipControl.getInstance().showTip(m_icon);
         }
      }
      
      private function onProtectOut(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function get protectClick() : Function
      {
         return this.m_protectFun;
      }
      
      public function set protectClick(param1:Function) : void
      {
         this.m_protectFun = param1;
      }
   }
}

