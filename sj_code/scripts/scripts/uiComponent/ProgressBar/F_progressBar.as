package uiComponent.ProgressBar
{
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   
   public class F_progressBar extends F_displayPlugin
   {
      
      private var m_bar:MovieClip;
      
      private var m_nowValue:int;
      
      private var m_maxValue:int;
      
      private var m_totalFrames:int;
      
      private var m_curFrame:int;
      
      private var m_textProgress:F_label;
      
      private var m_variable:int;
      
      public function F_progressBar(param1:MovieClip)
      {
         super(param1);
         this.m_bar = param1;
         if(Boolean(this.m_bar["fla_txtCount"]))
         {
            this.m_textProgress = new F_label(this.m_bar["fla_txtCount"]);
         }
         this.init();
      }
      
      public function get maxValue() : int
      {
         return this.m_maxValue;
      }
      
      public function set maxValue(param1:int) : void
      {
         if(this.m_maxValue == param1)
         {
            return;
         }
         this.m_maxValue = param1;
         this.update();
      }
      
      public function get nowValue() : int
      {
         return this.m_nowValue;
      }
      
      public function set nowValue(param1:int) : void
      {
         if(this.m_nowValue == param1)
         {
            return;
         }
         this.m_nowValue = param1;
         this.update();
      }
      
      private function init() : void
      {
         this.m_totalFrames = this.m_bar.totalFrames;
         this.m_maxValue = 100;
         this.m_nowValue = 0;
         this.m_curFrame = 1;
         this.m_bar.gotoAndStop(this.m_curFrame);
         this.update();
      }
      
      private function update() : void
      {
         var _loc1_:int = 0;
         if(Boolean(this.m_variable))
         {
            _loc1_ = this.m_totalFrames - int(Math.ceil((this.m_maxValue - this.m_nowValue) * 1 / this.m_variable * this.m_totalFrames));
            this.m_textProgress.text = this.m_nowValue + "/" + this.m_maxValue;
            this.m_curFrame = _loc1_;
            this.m_bar.gotoAndStop(this.m_curFrame);
            return;
         }
         _loc1_ = int(this.m_nowValue / this.m_maxValue * this.m_totalFrames);
         if(Boolean(this.m_textProgress))
         {
            this.m_textProgress.text = this.m_nowValue + "/" + this.m_maxValue;
         }
         if(_loc1_ < 1)
         {
            _loc1_ = 1;
         }
         if(_loc1_ > this.m_totalFrames)
         {
            _loc1_ = this.m_totalFrames;
         }
         if(this.m_curFrame == _loc1_)
         {
            return;
         }
         this.m_curFrame = _loc1_;
         this.m_bar.gotoAndStop(this.m_curFrame);
      }
      
      public function set nowVariable(param1:int) : void
      {
         this.m_variable = param1;
         this.update();
      }
   }
}

