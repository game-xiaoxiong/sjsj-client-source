package ui.loading
{
   import animation.*;
   import cfg.*;
   import control.*;
   import flash.display.*;
   import flash.filters.*;
   import flash.text.*;
   import ui.base.*;
   
   public class ReleaseBar extends Sprite implements ITween
   {
      
      private static var m_release:ReleaseBar;
      
      private var m_bar:FProgressBar;
      
      private var m_text:TextField;
      
      private var m_filters:ColorMatrixFilter;
      
      private var m_type:int;
      
      private var m_fadeTime:int = 500;
      
      private var m_curTime:int;
      
      private var m_complete:Boolean;
      
      public function ReleaseBar()
      {
         super();
         this.initBackground();
         TweenControl.getInstance().addTween(this);
      }
      
      public static function getInstance() : ReleaseBar
      {
         if(!m_release)
         {
            m_release = new ReleaseBar();
            Global.g_SceneManager.addChildToScene(m_release,8);
         }
         return m_release;
      }
      
      public function refreshBar(param1:int, param2:int, param3:int, param4:String = null) : void
      {
         this.m_type = param1;
         switch(this.m_type - 1)
         {
            case 0:
               this.m_text.text = param4;
               break;
            case 1:
               this.m_text.text = "骑  乘";
               break;
            case 2:
               this.m_text.text = "制  造";
         }
         if(this.m_complete)
         {
            this.renew();
         }
         if(!visible)
         {
            visible = true;
         }
         this.m_bar.maxValue = param3;
         this.m_bar.nowValue = param2;
      }
      
      public function breakBar() : void
      {
         this.m_complete = false;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_complete)
         {
            return;
         }
         this.m_curTime += param1;
         var _loc2_:Array = this.m_filters.matrix;
         if(this.m_curTime >= this.m_fadeTime)
         {
            visible = false;
            this.m_complete = true;
            this.m_curTime = 0;
            _loc2_[4] = _loc2_[9] = _loc2_[14] = _loc2_[19] = 0;
         }
         else if(this.m_curTime < this.m_fadeTime / 2)
         {
            _loc2_[4] = _loc2_[9] = _loc2_[14] = int(this.m_curTime / this.m_fadeTime * 255);
         }
         else
         {
            _loc2_[19] = -(int(this.m_curTime / this.m_fadeTime * 255));
         }
         this.m_filters.matrix = _loc2_;
         filters = [this.m_filters];
      }
      
      private function renew() : void
      {
         this.m_complete = true;
         this.m_curTime = 0;
         var _loc1_:Array = this.m_filters.matrix;
         _loc1_[4] = _loc1_[9] = _loc1_[14] = _loc1_[19] = 0;
         this.m_filters.matrix = _loc1_;
         filters = [this.m_filters];
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_bar = null;
         this.m_text = null;
         this.m_filters = null;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      private function initBackground() : void
      {
         this.m_filters = new ColorMatrixFilter([1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0]);
         var _loc3_:Bitmap = UIFactory.getBitmap("SJ_Skill_Release_Frame");
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_Skill_Release_Bar");
         this.m_bar = new FProgressBar();
         this.m_bar.bar = _loc1_;
         this.m_bar.barFrame = _loc3_;
         addChild(this.m_bar);
         var _loc2_:TextFormat = new TextFormat(null,13,16777215,false);
         _loc2_.align = "center";
         this.m_text = UIFactory.mkTmpText(90,18,false);
         this.m_text.defaultTextFormat = _loc2_;
         this.m_text.x = (width - this.m_text.width) / 2;
         this.m_text.y = (height - this.m_text.height) / 2;
         addChild(this.m_text);
         visible = false;
         this.m_complete = true;
         mouseEnabled = false;
         mouseChildren = false;
         x = (1000 - width) / 2;
         y = 440;
      }
   }
}

