package func.kingdom.ui
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.StorageBuildingData;
   import func.kingdom.other.OtherKingdomData;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class KingdomButtonPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_buttonArr:Array;
      
      private var m_textLevel:F_label;
      
      private var m_textFood:F_label;
      
      private var m_textStone:F_label;
      
      private var m_textBarrackStone:F_label;
      
      private var m_textStorage:F_label;
      
      private var m_storageProgress:F_progressBar;
      
      public function KingdomButtonPanel(param1:MovieClip, param2:Boolean = true)
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         super();
         m_content = param1;
         m_buttonArr = [];
         _loc4_ = 0;
         while(_loc4_ <= 8)
         {
            _loc3_ = m_content["fla_mc" + KingdomButton.BTN_NAME[_loc4_]] as MovieClip;
            if(_loc3_)
            {
               m_buttonArr[_loc4_] = new KingdomButton(_loc3_,_loc4_,param2);
            }
            _loc4_++;
         }
         m_textLevel = new F_label(m_content["fla_textLevel"] as TextField);
         m_textFood = new F_label(m_content["fla_textFood"] as TextField);
         m_textStone = new F_label(m_content["fla_textStone"] as TextField);
         m_textBarrackStone = new F_label(m_content["fla_textBarrackStone"] as TextField);
         m_textStorage = new F_label(m_content["fla_textStorage"] as TextField);
         m_storageProgress = new F_progressBar(m_content["fla_mcProgress"] as MovieClip);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update(param1:OtherKingdomData) : void
      {
         for each(var _loc3_:KingdomButton in this.m_buttonArr)
         {
            _loc3_.update();
         }
         var _loc2_:AbsBuildingData = param1.getBuildingData(1);
         m_textLevel.text = _loc2_.level.toString();
         var _loc6_:int = param1.getResById(34);
         var _loc4_:int = param1.getResById(33);
         var _loc5_:int = param1.getResById(36);
         m_textFood.text = _loc6_.toString();
         m_textStone.text = _loc4_.toString();
         m_textBarrackStone.text = _loc5_.toString();
         var _loc7_:StorageBuildingData = param1.getBuildingData(4) as StorageBuildingData;
         m_textStorage.text = _loc4_ + _loc6_ + _loc5_ + "/" + _loc7_.currentStorage;
         m_storageProgress.maxValue = _loc7_.currentStorage;
         m_storageProgress.nowValue = _loc4_ + _loc6_ + _loc5_;
      }
   }
}

