package uiComponent.group
{
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   
   public class F_numGroup extends F_displayPlugin
   {
      
      private var m_kMainView:MovieClip;
      
      private var m_vecNumMc:Vector.<MovieClip>;
      
      public function F_numGroup(param1:MovieClip)
      {
         super(param1);
         this.m_kMainView = param1;
         this.InitUI();
      }
      
      private function InitUI() : void
      {
         this.m_vecNumMc = new Vector.<MovieClip>();
         var _loc1_:int = 1;
         var _loc2_:MovieClip = this.m_kMainView["fla_mcNum" + _loc1_];
         while(Boolean(_loc2_))
         {
            this.m_vecNumMc.push(_loc2_);
            _loc2_.gotoAndStop(0);
            _loc1_++;
            _loc2_ = this.m_kMainView["fla_mcNum" + _loc1_];
         }
      }
      
      public function set NumValue(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this.m_vecNumMc.length)
         {
            _loc2_ = param1 % Math.pow(10,_loc3_ + 1) / Math.pow(10,_loc3_) + 1;
            this.m_vecNumMc[_loc3_].gotoAndStop(_loc2_);
            _loc3_++;
         }
      }
   }
}

