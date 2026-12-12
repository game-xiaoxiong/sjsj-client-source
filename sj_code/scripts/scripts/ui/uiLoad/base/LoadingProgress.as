package ui.uiLoad.base
{
   import flash.display.Bitmap;
   import ui.WindowNotClose;
   import ui.base.FProgressBar;
   import ui.base.UIFactory;
   import utils.TextFieldUtil;
   import wx.component.Label;
   
   public class LoadingProgress extends WindowNotClose
   {
      
      private static var m_width:int = 1000;
      
      private static var m_height:int = 800;
      
      protected var m_gphone:Bitmap;
      
      protected var m_resName:String;
      
      public var m_loadingBar:FProgressBar;
      
      public var m_loadRes:Label;
      
      public var m_progress:Label;
      
      public function LoadingProgress()
      {
         super();
         this.resetProgress();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         var _loc1_:Bitmap = UIFactory.getBitmap("NSJ_UILoad_Frame_PNG");
         var _loc2_:Bitmap = UIFactory.getBitmap("NSJ_UILoad_Bar_PNG");
         this.m_loadingBar = new FProgressBar();
         this.m_loadingBar.barFrame = _loc1_;
         this.m_loadingBar.bar = _loc2_;
         this.m_loadingBar.bar.x = 0;
         this.m_loadingBar.bar.y = 3;
         this.m_loadingBar.mouseChildren = false;
         this.m_loadingBar.mouseEnabled = false;
         this.m_loadRes = TextFieldUtil.getOneLabel(150,20,5046271);
         this.m_progress = TextFieldUtil.getOneLabel(100,20,5046271);
         this.m_progress.textAlign = "center";
         addElement(this.m_loadingBar);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_loadingBar.x = 370;
         this.m_loadingBar.y = 120;
      }
      
      public function resetProgress() : void
      {
         this.m_loadRes.text = "数据传输中，请稍后……";
         this.m_loadingBar.maxValue = 100;
         this.m_loadingBar.nowValue = 0;
         this.m_progress.text = "0%";
      }
      
      public function set progress(param1:int) : void
      {
         this.m_loadingBar.nowValue = param1;
         this.m_progress.text = param1.toString() + "%";
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = m_height;
         measuredWidth = m_width;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

