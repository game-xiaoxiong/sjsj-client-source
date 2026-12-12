package ui.newGuide
{
   import flash.display.MovieClip;
   
   public class GuideMcControl
   {
      
      public static const GUIDE_MC_SKILL:int = 1;
      
      public static const GUIDE_MC_MAINUI:int = 2;
      
      private static var g_instance:GuideMcControl;
      
      private var m_guideMcArr:Array;
      
      private var m_mcStateArr:Array;
      
      public function GuideMcControl()
      {
         super();
         m_guideMcArr = [];
         m_mcStateArr = [];
      }
      
      public static function getInstance() : GuideMcControl
      {
         if(!g_instance)
         {
            g_instance = new GuideMcControl();
         }
         return g_instance;
      }
      
      public function pushMovieClip(param1:MovieClip, param2:int) : void
      {
         m_guideMcArr[param2] = new OneGuideMc(param1,param2);
         initState(param2);
      }
      
      private function initState(param1:int) : void
      {
         var _loc3_:OneGuideMc = null;
         var _loc2_:GuideMcState = null;
         if(m_guideMcArr[param1])
         {
            _loc3_ = m_guideMcArr[param1] as OneGuideMc;
            if(m_mcStateArr[param1])
            {
               _loc2_ = m_mcStateArr[param1] as GuideMcState;
               _loc3_.showGuide(_loc2_.frame);
            }
            else
            {
               _loc3_.visible = false;
            }
         }
      }
      
      public function setMcState(param1:int, param2:Boolean, param3:int) : void
      {
         var _loc4_:GuideMcState = null;
         if(!m_mcStateArr[param1])
         {
            _loc4_ = new GuideMcState();
            m_mcStateArr[param1] = _loc4_;
         }
         else
         {
            _loc4_ = m_mcStateArr[param1] as GuideMcState;
         }
         if(!param2)
         {
            param3 = -1;
         }
         _loc4_.frame = param3;
         this.initState(param1);
      }
   }
}

