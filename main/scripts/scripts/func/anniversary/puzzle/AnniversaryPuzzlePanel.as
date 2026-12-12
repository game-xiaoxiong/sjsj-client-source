package func.anniversary.puzzle
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.Poster.PKposter;
   import func.anniversary.AnniversaryModule;
   import func.anniversary.handBookTask.AnniversaryHandBookControl;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.button.F_button;
   
   public class AnniversaryPuzzlePanel
   {
      
      private static const PUZZLE_COUNT:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_anniversaryPuzzleVec:Vector.<AnniversaryOnePuzzle>;
      
      private var m_backBoard:MovieClip;
      
      private var m_mcShopAdvertisement:MovieClip;
      
      private var m_btnGO:F_button;
      
      private var m_btnViewFashion:F_button;
      
      public function AnniversaryPuzzlePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_anniversaryPuzzleVec = new Vector.<AnniversaryOnePuzzle>();
         m_backBoard = this.m_content["fla_mcBackBoard"] as MovieClip;
         m_mcShopAdvertisement = this.m_content["fla_mcShopAdvertisement"] as MovieClip;
         m_btnGO = new F_button(this.m_mcShopAdvertisement["fla_btnGO"] as SimpleButton);
         m_btnViewFashion = new F_button(this.m_content["fla_btnViewFashion"] as SimpleButton);
         m_mcShopAdvertisement.visible = false;
         if(GameData.me.sex == 0)
         {
            this.m_backBoard.gotoAndStop(1);
         }
         else
         {
            this.m_backBoard.gotoAndStop(2);
         }
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            m_anniversaryPuzzleVec.push(new AnniversaryOnePuzzle(m_content["fla_mcOnePiece" + (_loc1_ + 1)] as MovieClip,m_content["fla_puzzle" + (_loc1_ + 1)] as MovieClip,m_content["fla_mcLight" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_btnGO.addEventListener("click",onOpenShop);
         m_btnViewFashion.addEventListener("click",onViewFashion);
      }
      
      private function onOpenShop(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView(true);
         AnniversaryModule.getInstance().closePanel();
      }
      
      private function onViewFashion(param1:MouseEvent) : void
      {
         PKposter.getInstance().openPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function allClear() : void
      {
         m_mcShopAdvertisement.visible = true;
      }
      
      public function refresh(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 12)
         {
            _loc4_ = AnniversaryHandBookControl.getInstance().getPuzzleStatusById(30033 + _loc3_);
            m_anniversaryPuzzleVec[_loc3_].status = _loc4_;
            if(_loc4_ == 2)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         if(_loc2_ >= 12)
         {
            allClear();
         }
      }
   }
}

