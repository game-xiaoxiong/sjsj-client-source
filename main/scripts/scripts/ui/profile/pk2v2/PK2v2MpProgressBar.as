package ui.profile.pk2v2
{
   import ui.base.FProgressBar;
   import ui.base.UIFactory;
   import wx.core.UIComponent;
   
   public class PK2v2MpProgressBar extends UIComponent
   {
      
      private const mpPoint:Array = [0,20,40,60,80,100];
      
      private var m_mpProgress:FProgressBar;
      
      private var m_mpGrid:FProgressBar;
      
      private var m_nowMP:int;
      
      private var m_maxMP:int;
      
      private var m_isBig:Boolean;
      
      private var m_iMpMode:int;
      
      private var m_superEvolutionType:int;
      
      public function PK2v2MpProgressBar(param1:Boolean)
      {
         m_isBig = param1;
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_mpProgress = new FProgressBar();
         m_mpGrid = new FProgressBar();
         m_maxMP = 100;
         m_iMpMode = 0;
         initName();
         initPos();
         addElement(m_mpProgress);
         addElement(m_mpGrid);
      }
      
      private function initName() : void
      {
         if(m_isBig)
         {
            m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar_Big");
            m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid_Big");
         }
         else
         {
            m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar_Small");
            m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid_Small");
         }
      }
      
      private function initPos() : void
      {
         if(m_isBig)
         {
            m_mpProgress.x = 5;
            m_mpProgress.y = 4;
         }
         else
         {
            m_mpProgress.x = 5;
            m_mpProgress.y = 3;
         }
      }
      
      public function set nowMp(param1:int) : void
      {
         if(m_nowMP == param1)
         {
            return;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         m_nowMP = param1;
         m_mpProgress.nowValue = m_nowMP;
         var _loc2_:int = mpPoint.length - 1;
         while(_loc2_ >= 0)
         {
            if(m_nowMP >= mpPoint[_loc2_])
            {
               m_mpGrid.nowValue = mpPoint[_loc2_];
               break;
            }
            _loc2_--;
         }
      }
      
      public function set MpMode(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         if(m_iMpMode == param1 && m_superEvolutionTypeLast == m_superEvolutionType)
         {
            return;
         }
         removeElement(m_mpProgress);
         removeElement(m_mpGrid);
         switch(param1)
         {
            case 0:
               if(m_isBig)
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar_Big");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid_Big");
               }
               else
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar_Small");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid_Small");
               }
               break;
            case 1:
            case 2:
               if(m_isBig)
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_ApProgressBar_Big");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_ApGrid_Big");
               }
               else
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_ApProgressBar_Small");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_ApGrid_Small");
               }
               break;
            case 3:
               _loc2_ = "Small";
               _loc4_ = "";
               _loc5_ = "SJ_PKView_ProgressBar_";
               _loc3_ = "SJ_PKView_Grid_";
               if(m_isBig)
               {
                  _loc2_ = "Big";
               }
               if(m_superEvolutionType > 0)
               {
                  _loc4_ = "_3_" + m_superEvolutionType;
               }
               else
               {
                  _loc5_ = "SJ_PKView_MpProgressBar_";
                  _loc3_ = "SJ_PKView_MpGrid_";
               }
               m_mpProgress.bar = UIFactory.getBitmap(_loc5_ + _loc2_ + _loc4_);
               m_mpGrid.bar = UIFactory.getBitmap(_loc3_ + _loc2_ + _loc4_);
         }
         addElement(m_mpProgress);
         addElement(m_mpGrid);
         m_iMpMode = param1;
      }
      
      public function set superEvolutionType(param1:int) : void
      {
         m_superEvolutionTypeLast = m_superEvolutionType;
         m_superEvolutionType = param1;
      }
   }
}

