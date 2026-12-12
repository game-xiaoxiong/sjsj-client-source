package func.PKRace.recordRank
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   
   public class PKRaceRecordPage1
   {
      
      private var m_rankVec1:Vector.<PKRaceRecordRankGrid>;
      
      private var m_rankVec2:Vector.<PKRaceRecordRankGrid>;
      
      private var m_content:MovieClip;
      
      private var m_txtList1:F_label;
      
      private var m_txtList2:F_label;
      
      private var m_mcList2:MovieClip;
      
      public function PKRaceRecordPage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:PKRaceRecordRankGrid = null;
         var _loc2_:int = 0;
         _loc3_ = null;
         m_rankVec1 = new Vector.<PKRaceRecordRankGrid>();
         m_rankVec2 = new Vector.<PKRaceRecordRankGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc3_ = new PKRaceRecordRankGrid(m_content["fla_mcList1"]["fla_mcRank" + _loc1_]);
            m_rankVec1.push(_loc3_);
            _loc1_++;
         }
         m_mcList2 = m_content["fla_mcList2"];
         m_mcList2.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = new PKRaceRecordRankGrid(m_content["fla_mcList2"]["fla_mcRank" + _loc2_]);
            m_rankVec2.push(_loc3_);
            _loc2_++;
         }
         m_txtList1 = new F_label(m_content["fla_mcList1"]["fla_txtStage"]);
         m_txtList1.text = "上期前三榜";
         m_txtList2 = new F_label(m_content["fla_mcList2"]["fla_txtStage"]);
      }
      
      public function refresh(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Date = null;
         if(param1.length == 0)
         {
            this.showVisible(false);
         }
         else
         {
            this.showVisible(true);
            this.m_mcList2.visible = param1.length > 1;
            if(param1.length > 1)
            {
               _loc3_ = int(param1[1].time);
               _loc2_ = new Date(_loc3_ * 1000);
               m_txtList2.text = _loc2_.getMonth() + 1 + "." + _loc2_.getDate() + "期前三榜";
               resetGridData(param1[1],this.m_rankVec2);
            }
            resetGridData(param1[0],this.m_rankVec1);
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
      
      public function showVisible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

