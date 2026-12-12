package ui.profile.base
{
   import ui.base.FProgressBar;
   import ui.base.UIFactory;
   import wx.core.UIComponent;
   
   public class MpProgressBar extends UIComponent
   {
      
      private const mpPoint:Array = [0,0.2,0.4,0.6,0.8,1];
      
      private var m_mpProgress:FProgressBar;
      
      private var m_mpGrid:FProgressBar;
      
      private var m_nowMP:int;
      
      private var m_maxMP:int;
      
      private var m_iMode:int;
      
      private var m_superEvolutionType:int;
      
      private var m_superEvolutionTypeLast:int;
      
      public function MpProgressBar()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_mpProgress = new FProgressBar();
         m_mpGrid = new FProgressBar();
         m_maxMP = 100;
         m_iMode = 0;
         m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar");
         m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid");
         m_mpProgress.x = 4;
         m_mpProgress.y = 4;
         addElement(m_mpProgress);
         addElement(m_mpGrid);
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
            if(m_nowMP / m_maxMP >= mpPoint[_loc2_])
            {
               m_mpGrid.nowValue = mpPoint[_loc2_] * 100;
               break;
            }
            _loc2_--;
         }
      }
      
      public function set maxMp(param1:int) : void
      {
         if(param1 <= 0 || m_maxMP == param1)
         {
            return;
         }
         m_maxMP = param1;
         m_mpProgress.maxValue = param1;
      }
      
      public function reSetMp() : void
      {
         m_mpProgress.nowValueReset = m_nowMP;
         var _loc1_:int = mpPoint.length - 1;
         while(_loc1_ >= 0)
         {
            if(m_nowMP / m_maxMP >= mpPoint[_loc1_])
            {
               m_mpGrid.nowValueReset = mpPoint[_loc1_] * 100;
               break;
            }
            _loc1_--;
         }
      }
      
      public function set MpMode(param1:int) : void
      {
         if(m_iMode == param1 && m_superEvolutionTypeLast == m_superEvolutionType)
         {
            return;
         }
         removeElement(m_mpProgress);
         removeElement(m_mpGrid);
         switch(param1)
         {
            case 0:
               m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar");
               m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid");
               break;
            case 1:
            case 2:
               m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_ApProgressBar");
               m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_ApGrid");
               break;
            case 3:
               if(m_superEvolutionType == 1)
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_ProgressBar_3_1");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_Grid_3_1");
                  break;
               }
               if(m_superEvolutionType == 2)
               {
                  m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_ProgressBar_3_2");
                  m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_Grid_3_2");
                  break;
               }
               m_mpProgress.bar = UIFactory.getBitmap("SJ_PKView_MpProgressBar");
               m_mpGrid.bar = UIFactory.getBitmap("SJ_PKView_MpGrid");
         }
         addElement(m_mpProgress);
         addElement(m_mpGrid);
         m_iMode = param1;
         reSetMp();
      }
      
      public function set superEvolutionType(param1:int) : void
      {
         m_superEvolutionTypeLast = m_superEvolutionType;
         m_superEvolutionType = param1;
      }
   }
}

