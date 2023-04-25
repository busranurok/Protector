//
//  OnboardingViewController.swift
//  Protector
//
//  Created by BusranurOK on 29.01.2023.
//

import UIKit

class OnboardingViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var buttonNext: UIButton!
    @IBOutlet weak var pageControl: UIPageControl!
   
    var slides : [OnboardingSlide] = []
    var currentPage = 0 {
        
        didSet {
            
            pageControl.currentPage = currentPage
            
            if currentPage == slides.count - 1 {
                
                buttonNext.setTitle("LETS_START".localized(), for: .normal)
                
            }else {
                
                buttonNext.setTitle("FORWARD".localized(), for: .normal)
                
            }
            
        }
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        collectionView.delegate = self
        collectionView.dataSource = self
        
        buttonNext.titleLabel?.font =  .systemFont(ofSize: 20.0, weight: .bold)
       
        slides = [
            OnboardingSlide(title: "DONT_FORGET_PASSWORD".localized(), description: "SAVE_ALL_PASSWORD_WITH_ONE".localized(), image: UIImage(named: "password")!),
            OnboardingSlide(title: "CARE_YOUR_SECURITY".localized(), description: "DONT_SHARE_PASSWORD".localized(), image: UIImage(named: "hacker")!),
            OnboardingSlide(title: "POSSIBILITY_TO_SHARE".localized(), description: "SHARE_WITH_ANYWAY".localized(), image: UIImage(named: "send")!)
             ]
       
    }
    
    @IBAction func clickedNextButton(_ sender: Any) {
        
        if currentPage == slides.count - 1 {
            
            let controller = storyboard?.instantiateViewController(identifier: "HomeNavigationView") as! UINavigationController
            controller.modalPresentationStyle = .fullScreen
            controller.modalTransitionStyle = .flipHorizontal
            present(controller, animated: true)
            
        }else {
            
            currentPage += 1
            
            let indextPath = IndexPath(item: currentPage, section: 0)
            collectionView.scrollToItem(at: indextPath, at: .centeredHorizontally, animated: true)
            
        }
        
        buttonNext.titleLabel?.font =  .systemFont(ofSize: 20.0, weight: .bold)
       
    }
    
}

extension OnboardingViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return slides.count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: OnboardingCollectionViewCell.identifier, for: indexPath) as! OnboardingCollectionViewCell
        cell.setup(slides[indexPath.row])
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
        
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        
        let width = scrollView.frame.width
        currentPage = Int(scrollView.contentOffset.x / width)
        
    }
    
}
