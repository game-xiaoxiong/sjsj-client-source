package func.explore.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.explore.data.ExploreClueConfigData;
   import func.explore.data.ExploreClueConfigDataItem;
   import func.explore.data.ExploreData;
   import uiComponent.window.WindowPage;
   
   public class TabPageClue extends WindowPage
   {
      
      private var m_txtClueInfo:TextField;
      
      private var m_clueItemUIVec:Vector.<ClueItemUI> = new Vector.<ClueItemUI>();
      
      public function TabPageClue(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc3_:ClueItemUI = null;
         var _loc5_:ExploreClueConfigDataItem = null;
         super.initName();
         m_txtClueInfo = m_content["fla_txtClueInfo"];
         var _loc1_:Vector.<SimpleButton> = new Vector.<SimpleButton>();
         var _loc2_:Vector.<MovieClip> = new Vector.<MovieClip>();
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 15)
         {
            _loc3_ = new ClueItemUI(m_content["fla_mcClueMask" + (_loc4_ + 1)],m_content["fla_mcClueMark" + (_loc4_ + 1)],_loc4_);
            _loc3_.addEventListener("click",onClueClick);
            m_clueItemUIVec.push(_loc3_);
            _loc5_ = ExploreClueConfigData.getInstance().clueDic[_loc4_ + 1] as ExploreClueConfigDataItem;
            _loc4_++;
         }
         m_txtClueInfo.text = "请点击拼图查看相应的线索";
      }
      
      protected function onClueClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:ClueItemUI = param1.target as ClueItemUI;
         switch(_loc2_.status)
         {
            case 0:
               _loc3_ = "未获得此线索，派出武魂探查去寻找线索吧。";
               break;
            case 1:
               _loc3_ = _loc2_.clueItemData.clueInfo;
               ExploreData.getInstance().getClueData(_loc2_.index).clueStatus = 2;
               _loc2_.status = 2;
               _loc2_.updateWhenOpenPanel();
               break;
            case 2:
               _loc3_ = _loc2_.clueItemData.clueInfo;
         }
         m_txtClueInfo.text = _loc3_;
      }
      
      override public function addInit() : void
      {
      }
      
      override public function removeInit() : void
      {
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         updateClue();
      }
      
      public function updateClue() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 15)
         {
            m_clueItemUIVec[_loc1_].status = ExploreData.getInstance().getClueData(_loc1_).clueStatus;
            m_clueItemUIVec[_loc1_].updateWhenOpenPanel();
            _loc1_++;
         }
      }
   }
}

