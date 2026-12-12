package func.PKRace.recordRank
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceRecordRankList extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_txtStage:F_label;
      
      private var m_rankVec:Vector.<PKRaceRecordRankGrid>;
      
      public function PKRaceRecordRankList(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
         this.m_view.visible = false;
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PKRaceRecordRankGrid = null;
         m_txtStage = new F_label(m_view["fla_txtStage"]);
         m_rankVec = new Vector.<PKRaceRecordRankGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new PKRaceRecordRankGrid(m_view["fla_mcRank" + _loc1_]);
            m_rankVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function refresh(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Date = null;
         if(param1)
         {
            _loc3_ = int(param1.time);
            _loc2_ = new Date(_loc3_ * 1000);
            m_txtStage.text = _loc2_.getMonth() + 1 + "." + _loc2_.getDate() + "期前三榜";
            resetGridData(param1,this.m_rankVec);
            this.m_view.visible = true;
         }
         else
         {
            this.m_view.visible = false;
         }
      }
      
      public function resetGridData(param1:Object, param2:Vector.<PKRaceRecordRankGrid>) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.playerList;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            param2[_loc4_].setData(_loc3_[_loc4_]);
            _loc4_++;
         }
      }
   }
}

