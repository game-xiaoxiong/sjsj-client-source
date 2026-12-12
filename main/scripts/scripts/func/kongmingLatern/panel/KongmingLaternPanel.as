package func.kongmingLatern.panel
{
   import flash.display.MovieClip;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingAllData;
   import func.kongmingLatern.panel.fail.KongmingLaternFailed;
   import func.kongmingLatern.panel.prepare.KongmingLaternPrepare;
   import func.kongmingLatern.panel.success.KongmingLaternSuccess;
   import uiComponent.myInterface.IWindowPage;
   
   public class KongmingLaternPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_pageArr:Array;
      
      private var m_curPage:int;
      
      public function KongmingLaternPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPage();
      }
      
      private function initPage() : void
      {
         m_pageArr = [];
         m_pageArr[1] = new KongmingLaternPrepare(m_content["fla_mcPrepare"] as MovieClip,1);
         m_pageArr[2] = new KongmingLaternSuccess(m_content["fla_mcSuccess"] as MovieClip,2);
         m_pageArr[3] = new KongmingLaternFailed(m_content["fla_mcFailed"] as MovieClip,3);
         this.openToPage(1);
      }
      
      public function addInit() : void
      {
         for each(var _loc1_:IWindowPage in m_pageArr)
         {
            _loc1_.addInit();
         }
      }
      
      public function removeInit() : void
      {
         for each(var _loc1_:IWindowPage in m_pageArr)
         {
            _loc1_.removeInit();
         }
      }
      
      public function openToPage(param1:int) : void
      {
         m_curPage = param1;
         for each(var _loc2_:IWindowPage in m_pageArr)
         {
            if(_loc2_.index == param1)
            {
               _loc2_.visible = true;
               _loc2_.refresh(0);
            }
            else
            {
               _loc2_.visible = false;
            }
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         if(_loc1_.realActWishId == 0)
         {
            this.openToPage(1);
         }
         else if(_loc1_.realActWishId < 0)
         {
            this.openToPage(3);
         }
         else if(_loc1_.readActRewarded)
         {
            this.openToPage(1);
         }
         else
         {
            this.openToPage(2);
         }
      }
   }
}

