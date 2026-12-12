package func.PKRace.rank
{
   import flash.display.MovieClip;
   import func.PKRace.PKRaceControl;
   import uiComponent.F_displayPlugin;
   
   public class PKRaceGroupPanel extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_matchVec:Vector.<PKRaceGroupGrid>;
      
      private var m_page:int = 8;
      
      private var m_mcTips:MovieClip;
      
      public function PKRaceGroupPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:PKRaceGroupGrid = null;
         var _loc1_:int = 0;
         m_matchVec = new Vector.<PKRaceGroupGrid>();
         _loc1_ = 1;
         while(_loc1_ <= m_page)
         {
            _loc2_ = new PKRaceGroupGrid(m_content["fla_mcItem" + _loc1_],1);
            m_matchVec.push(_loc2_);
            _loc1_++;
         }
         m_mcTips = m_content["fla_mcTips"] as MovieClip;
         m_mcTips.visible = false;
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().groupMatchList;
         _loc2_ = 0;
         while(_loc2_ < m_page)
         {
            m_matchVec[_loc2_].setData(_loc1_[_loc2_]);
            _loc2_++;
         }
         m_mcTips.visible = !PKRaceControl.getInstance().checkEnterGroup();
      }
   }
}

